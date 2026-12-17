Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506026;
	b=4onk0yTRuFVKR49/GN09a/YsuNpKjfIJPTSi5um46wmkeircxThXRxZfQj/2AGaxFN45
	 VOHv9fKwZvfDpboPtHuwAzzAcFcvsNpWUTBocTqaKipRDlqrPvN589vaY0iOuVaVoArtj
	 an7NGslWMyGDiNLcLDZcPeQOZNKEm2IWhdxP+diI2wbWuVvS5XbkSXLzrj+Aq4f8NK0WX
	 fPTmHmy9iwh0r+iy3cjXjoIfLJjERb+juF1ByxsAQWfyN3xAufNfCrB8effxkgadsMXGN
	 nHMmOrkzlpI+YIz4xmVv4WcV7iWGeAJrvrf9x18PKaNT7uC6Gu6MPmBjbn6uA9CVDjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3p5JNfZzd4yPlZZlO02yC218Do6N/ot4b2yszrbbhKI=;
	b=WdiL1VIRT17v8lIw2HJMccGbtnUd6PyZlQtTyLmBcIaxEhCJhiq52RXC9d/VioEuUBg9
	 LV2wnyE24wrFDabIfixXgnD+nkXTDPh+YGmG0Duc6XAEEp8Ib4VDrqzhjxDjl7wxYudU+
	 c2FED2VhUuvoOYnBI0Mn8s6ll6el6r4YYYJl3aTKGmPehBPKbfk5qQhBWBajyPsmJNNgu
	 WMY65+4yMNBCpW9J5T8rwGVi7PF2QXvrfY+f75MHxoUwFPujUCsRaMgd15/TZo60ZjnVo
	 h4rCQTyXUtGT4COm/NjxhFCQ/Eh8KAa8UKvFKNGGcXwpnEcZ7fHr1u44lKg5eeJfH3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHoN9c0S;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89036606A69D
	for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 11:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89036606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHoN9c0S
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso494742e87.2
        for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 03:13:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506025; x=1798110825; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3p5JNfZzd4yPlZZlO02yC218Do6N/ot4b2yszrbbhKI=;
        b=HHoN9c0SZo2m5ZZTxl9KAAzyKsKoL0akab/1BBRshQ8+Lj+qtggSg9TlrWdKMge8mW
         zcf6BB61ZrghG2msUaRmzxhfyhqGj/8elAYGVgIMp2+65nCER1sz/SxqGYiHpyhWp3UZ
         aZsJMmAgisn6RZ6hAcjQsMOj1UvyxORUJR6pxY7hJr/6SR7sL4XJVkaXkCt1VlSQJUTN
         7j7KXjBWnw6UG+wyJq+F+Y5eIb8L2NJlGj7HUD8gATxGfZJexzPKcAdPkVeTW62ZpgEP
         oEV72QhyHjIuUvz6z5kDZMnes49JBcBL2fJzTBq5nRWO7qEXp5fmBhq0UQED8BWIQe/4
         C05Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506025; x=1798110825;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3p5JNfZzd4yPlZZlO02yC218Do6N/ot4b2yszrbbhKI=;
        b=QAbpF/H1ZpEtZSiwOZ9kjhhmsE6ydQ92RqqUAcp9Pyc7yDh4WMjO87BRoE30BhmL82
         P0pzYfkUPQZr344a9HI7CKdiyYf6B/MqK6Nh+gSF+XA8z+IN2FJpqgj63lN3gCw0VUGb
         k5zOGIXKRMaYmaimIIe9VB8lpJJcf3KJV1ccYHjros58iMpOx0GXA73IEcJnLxy5UklU
         a3k98gux+EonHAfMXL2I8wncyGmH+TMk6B4CzRgS3PB5dsRKgsmGphqyy3Gqsj7kGpdr
         qvXDRuMhH+vS9LjatFhUH4o5hH6WfRVIMgBRQuTJvYUg9oB2UJkJwb9IJxRMN6aqKlIr
         hb9g==
X-Forwarded-Encrypted: i=1; AL+hErEwEz+1YP0/unZ340hJvX+Cj/aVUAiitNXz/kv/LJRuCaw10T4iYoUSpMsZJjikVJF9jrRJZzk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHSPdI78kRd3qAqM9KRESoPkgFX8puZVdzvKDzCNYpq+5vwkXBO
	a/riFmC5l+ncrY2Vl9ArqRd1y6mVb7C0FQFnLTjx6h2pZw67U+6ICwHG
X-Gm-Gg: AZFdTZdrsxDIQ/Brl23hvWKKdxD5gIM8axjin89pam459jR20mnYb5i6UMDaT8PK7fu
	m+g8Z8EXptCt4ryiRa0Wh1gKoYhB1qi/zFwb3Gh8H2hYiWJIUI4QrYPqhyv7icUGfnCG/sofWuR
	YpZobcDA25erxalJXYAp+nuImxEK5Eqzx2JeAEJlz2hpp6r5YOOLoNW91oba8FOab5T8W+CqJBi
	w0Lvb/mIa9XZJ8HEUusT/l0+u6aIXuq+y7Iwc9l8ayr4Se3PFveWZm0caxKCXjasTDRaPWBu2jP
	b4MJqLjsuCsjmr08A74iCMXeG6okVqxUM+Mldnmiu+MXYkbUUdFlNrbpEIDXxcLgwT2P+egHj3d
	UODEbgQRk0aEQRv+/y8h+HGrMObiEPsnCyrw1fn1k/Bh88oChw7E9XlQO0mKlI7y91k5ByMHRoo
	G205t3Rl3S9AJeM9aD3aNUS7ZqGi8tF/4nACd0DdBWuZWBHX4CY3+9pZpsEQgPqLaaYrgYq2o3X
	DcqSw0Hi6J6l4ZPaF3Y1E2hCf7qVNpLxDKTGX5xsiWqWvMAsDZqro8TI1HU7M9Kg6bGqORA32gZ
	gJIMk4k3jkT4vOsWwvpgHHd+ox6EMEVD+oL/X8Ej2Pt/HgQDLil0Wg8FjiRH4HYy94MoBAORide
	1vthk1Q5kXbVRw4mYKBWwT7TRUV8FvIcxtiJ5AdqMbhi5Y/Kas/q/cYlIOlMIHQe7QynZzRjyjc
	9BUVjXfdjohR81r85d09HBWNDwotSRNmqjB5C5tM+OvkJUkIiFiof7XtnPipMBh5jkc2XuYUKmP
	fcSLTdAxj35sa3opVkf54qimKtyDagF5w==
X-Received: by 2002:a05:6512:3454:b0:5bf:b6e9:7d58 with SMTP id 2adb3069b0e04-5c55af2ba03mr266387e87.46.1797506024491;
        Thu, 17 Dec 2026 03:13:44 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4f3sm1707828e87.72.2026.12.17.03.13.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:13:43 -0800 (PST)
Message-ID: <70e8f487-ac2d-4704-ab2e-4ecc5ae07b93@gmail.com>
Date: Thu, 17 Dec 2026 12:13:42 +0100
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>,
 Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
 Christian Brauner <brauner@kernel.org>, syzbot <syzbot@kernel.org>,
 linux-usb@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com,
 syzbot@lists.linux.dev
References: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
 <20261217100828.64336-1-krystianmkaniewski@gmail.com>
 <2026121714-directory-doing-5370@gregkh>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <2026121714-directory-doing-5370@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 11:31, Greg Kroah-Hartman wrote:
> On Thu, Dec 17, 2026 at 11:08:28AM +0100, Krystian Kaniewski wrote:
>> Hi,
>>
>> I reviewed and tested this version. Adding Neill, who maintains the
>> gadget code now, and Christian and linux-fsdevel for the VFS side.
> 
> There is no context here at all, sorry.  Please always properly quote
> your emails, and don't use a LLM to write them :(
You're right, and I'm sorry.

I'm still fairly new to communication on the kernel mailing lists.
English is not my first language, so I use AI mainly to help me improve
wording, grammar, and clarity. I also failed to quote the relevant
context when adding new recipients.

I understand the problem. I will make sure future replies include the
relevant quoted context

Thanks,
Krystian
