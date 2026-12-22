Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953769;
	b=v2EartbkoSzQPB0HxCe6dgzd/hQgIoGVlzTSc2n55DFfUo+5hMTOyDTyuXWoke2JVNlP
	 aVfeM0lPMizeqH0tU7nQIBCLcC3yedZ8c323FrowbJ0lS/ZQw7ZR/1lZhjifAM2/5Q/LO
	 vqdzR5kU5YukuWFi8W8P4ZFosyvm5iLvYpHR33RT0qum8ILUKygy2y7oD7etQeQmrWek1
	 Q51/C0ZZz84PBlaqVh/ifxiaqF59T56IQZ8t8CcMrDWVmlSbexQij6TTOng9lcIWFL1jm
	 JUoa3fXOlh50uRnogiMyTuUs8ZpmHff8Z00n/V3FIy0YTZ69Fc+mcXauZhmGwBm+sRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Q6jOIz5TOi2zK6KGlo4H4khyrhYnu9aEIxDSJnTgV+A=;
	b=PBjD/r8QWA4xS91QKvQb6YMrR2bSzI4MfgVLoArRYLRXaKdxRGD+Nu4hHwlKcV652Mpw
	 eyvGs0DSqiYpZjGmLASTbYO+cx2oWimpWTpUFBy5TujqSkHqrRWU3NvQr+vWanmsVzt8v
	 KJ9OUQq5PVziZbkFFIYa9ggLG97O195Wn+6HaZa7oDtEjI/b4XZhHSDdYirjlRkoTmIVf
	 gzPSNMAL01dwQw7oyxbQc4VNpwIpbDaS45LyytLHP/GwlYcl6hVhsK9+RCgjkLO7DRRfn
	 dKNRvEYw28/uOitThJ+PzmY5W2puK1gwlOWQZuCq9jTwpiXvaMJvLM/bEEjirdeNwfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=DLZqTpj2;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721AD606A333
	for <syzbot@lists.linux.dev>; Tue, 22 Dec 2026 15:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 721AD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=DLZqTpj2
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-95157d59e0cso91990985a.2
        for <syzbot@lists.linux.dev>; Tue, 22 Dec 2026 07:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797953768; x=1798558568; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q6jOIz5TOi2zK6KGlo4H4khyrhYnu9aEIxDSJnTgV+A=;
        b=DLZqTpj2noKphotU1KzUDP/EyxkGTfKak8VfCH20SGlgeofkDqM0k/P/K7X9lMiTd/
         chS2nKxx7UfmGtwTEzaTfOOBPB68CuxgeoPTZGIFMVZYHNqIFLnK6kV/t9Ha0YzQ1CGf
         mh91/bzhpkyu1EbpeEkd0hzIhtklH7rNDsXvO4bNxgVD6sGhWvLw674BA/fxc8uN+GlJ
         Y+d6TTx8S5Swe2kAJqTj3Z4bgjcS+x+sEACgeDA0OvrlVGR/5Fo1QlXHqrnsUFdrHSvE
         M9yTp/SI4iIsYBG0N4gZVqd+RMIEmagZTKU/jBKYqt4OUm1jazH6374J5idyifuV5+WQ
         ISHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953768; x=1798558568;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6jOIz5TOi2zK6KGlo4H4khyrhYnu9aEIxDSJnTgV+A=;
        b=wpj2pn5asV039jZbASHdK87nroKNjS/XsfyJAKf6u5gUA4pxULKwYHWlpKti11vcvJ
         UwKrmNW/QtocfqBw8LOmsxXEij1u8A3sP0klNEREVuypv3KG6Cg6otsqahVMiC1THEqx
         8rPW7Ieci35obV22eeu9xb1zmoSW2Zx06YSRHQyGhc802U+Lv/uAku48K72TngwUFOza
         t5ZjpeGUNeDlngqV2idTkcEZyZtcZqro5LOD9WeW2gslMKIMOqfWK00g0J1/LLq2Gm6c
         FaEfb5UOB92wO257UUHt+9A9EHrEK0dz1J2XvcKXir5Tbh5iyKc7yehY1KGxhA4iA+Qq
         1A7A==
X-Forwarded-Encrypted: i=1; AL+hErE7Jg20hZp16oRzR8PPEQovBkzpZ+5MP7NWuZrRtgwXGR4wGGu69YZoG5eV9Q1prErg3JF3Ass=@lists.linux.dev
X-Gm-Message-State: AB4q+uFJDAxE7mVT9Gqg01iqZIPfi1zbf+GoQ+7TTS66vR7S3s+TZbf0
	P4FrXazs+caZEvL3k7W5HqWm7mTXHdMuqAKa/LoGV0QFDJbqlJjTw8R8YMFifeyH9Q==
X-Gm-Gg: AZFdTZcmsPMnhNlVDNLZf42cuyY0D2hi+cis8AiVwPO1vEJuVxWcRdTM8U46RDyUelz
	fOY4qgcDm7oGo8+quTsHy9Sdn1e5gRa+3ON091xggMD62YQP7NucBkQjS3djhx7pDLfs5RRIChB
	jE+A+zTteesyIFZ0xJvWPDiUYqcup3UvWMFPOtGcA1MTi3O2M/rwFKMYQ5sc9BmG7oqSUHmrguS
	v8IcFTmNZy8ZV1CwTlEKdhyVYBKf8B1D0qvhbV7j0M6Cwn6MRp8mPBEL40YVKff2VfDiYQlRW/4
	RRNa9kqxj1TbWwCSLxcOhKrZhjwTBPfztBgGqbKXAs0yXBYht+t4AsF+EdJv5hImT40XT7AxFny
	vvxM9wf/yliEaUtwRR+iBxviM0PX8KC4MMH9/8yuBgnO5rDt5kSYsfj0Y0dpKbS/I9Kdst6bX7d
	E5R2oG4BvOELBqFGdZs1pajXt1/TJV6kACZxDAFzdNKeNBhZlv/kjmIZhLDhF5JsRuvQmBAeDV8
	SkK1twGEmS716oEPdbD9pzd2ylFNB0RiBi+Jno/KnWlBDuWK8Bb+5iioQHa/niQjZ+Tpo7yeB88
	oxzefkXeE4wJAp/a6TsX7MD7YRYjS0wvkXOoZzdB0s6N5fGjhp0=
X-Received: by 2002:a05:620a:410c:b0:947:9410:f076 with SMTP id af79cd13be357-9562be1223cmr436522885a.55.1797953768270;
        Tue, 22 Dec 2026 07:36:08 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm732919885a.33.2026.12.22.07.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:36:07 -0800 (PST)
Date: Tue, 22 Dec 2026 10:36:05 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
	Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev
Subject: Re: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Message-ID: <b2f6dc55-7c79-4d46-8c1a-e94c41cca331@rowland.harvard.edu>
References: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
 <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
 <33ec8288-729a-4251-aac1-b55d6ebe2b52@gmail.com>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <33ec8288-729a-4251-aac1-b55d6ebe2b52@gmail.com>

On Tue, Dec 22, 2026 at 01:47:07PM +0100, Krystian Kaniewski wrote:
> On 12/21/26 17:26, Alan Stern wrote:
> > Why doesn't the new code also require the sb_writers lock, given that 
> > it's doing basically the same thing as the old code?
> The extra sb_writers lock comes from looking up the last component of
> the path, not from opening the file itself. When filp_open() opens a
> file with O_RDWR and the last component is not cached, the slow lookup
> calls mnt_want_write(). This is the recursive lock in the report.
> 
> kern_path() resolves the path without taking that write lock. Then
> file_open_root(&path, "", ...) opens the path returned by kern_path().
> The empty name means there is no last component to look up, so the
> mnt_want_write() call is skipped.

I have to wonder why the lookups in filp_open() and kern_path() behave 
so differently, even though they do pretty much the same thing.  This 
seems like something that should be fixed in the VFS subsystem (although 
I don't know anything about how it works so my feeling doesn't count for 
much).

> The same empty-name file_open_root() pattern is already used by the
> open_by_handle_at() code in fs/fhandle.c and by namespacefs in
> fs/nsfs.c.
> 
> The permission checks and the actual file open still happen. Only the
> lookup step that caused the recursive sb_writers lock is avoided.

Okay, that's fine.  Please resubmit the patch, including this 
explanation of how it works in the patch description.  Also, add a very 
brief comment in the code, explaining why the two-step lookup and open 
is needed (i.e., to avoid locking problems if the file being opened is 
in the same configfs filesystem as the parameter file).

Alan Stern
