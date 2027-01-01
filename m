Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843626;
	b=qI8CFjzDz0BQvzoXEvYxWVEtcYsyFP/O5eBq8I9+OZcfGZPD7Y5RfJq4cmSCtpKpjzeh
	 rl+Gj9BZ6q4U+jxmG7G6bYSCe/vf5ZLsfA/u2oKnQtfjfm9Uns766IceoGaPqw7RpZ+uT
	 XpF38USvnogZlNA+XdryCw882hzMK1MizK6SwOvSmuC3v3HLM1fKM+tTNtJX7HQaFpJDT
	 cM14FWtgFkPt6kwwXv5nwjRuglqTrCFcQbxoPgFcsSfya+3sFEOBZvequuJoEI8iGOkux
	 Iq0qX8UJ2jTDkW4gCnm49nCqMpcW2duouiLftDLjnXvrBTH6GtHHmCz8bZ+Wr2irY3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type;
	bh=OQJKeOfZLFHD04F/YZRA1CBnza1mHp8Fykqr7PvPMNI=;
	b=T51QBux9J78FDPLjhh1r7JIGTySRzUGsvl1sAdcIYViBnM0GaAFV+aUSVxFPudmpEaCB
	 N43LtdvrAgZWM1EqoWzZ0syuTKTOIsl383Bk+g6PNDdJ4Oz2P4i/YI5gH7Pu8X1ur3B7b
	 NOWO69Ze2cSnS/ppdlDLInmhGRRywtoJBQ8YIL1MxvOgbaRT0B5NSLelVoCfx782dVgdd
	 PHWBkiqT95SOoXgtn7xF7Q9cPBVa7VH2ukexZGsxOPtrUd24AiXP7dK435BzlXQXoN8Ts
	 GrDxQk3i1LM9T6sgItDJdKWp4+0C8SXVMf2jwi9nKfR0jzyF2jDcw/CzAURl8UN0Fzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtbEv3hU;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0841606A31F
	for <syzbot@lists.linux.dev>; Fri,  1 Jan 2027 22:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0841606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtbEv3hU
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9243e459b1aso116525516d6.1
        for <syzbot@lists.linux.dev>; Fri, 01 Jan 2027 14:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798843625; x=1799448425; darn=lists.linux.dev;
        h=content-type:references:in-reply-to:subject:cc:to:from:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OQJKeOfZLFHD04F/YZRA1CBnza1mHp8Fykqr7PvPMNI=;
        b=OtbEv3hUcgqpg962m2GRFZ8kdqt7Ohs6xcxwL/5mFSjP3IspGNqeiBIcD8R2WE7aJ6
         kA/H3ooc/iT0JzwSECEWWwuiMaa7/CBDRSlXMuiOI4L4G5hWf3q8CGXz4lCyKY8DyUoq
         hDXCacwQcy+goqBE+0tdlI4D9DvoR0PWoJRycu7XUKZa/3u+w4X/KxU11ZHbrfRmRYXX
         J7qbf7quvlQDwPExAfKFRlThtjdndvKr7DV30A+J2HzLFLuziCiC4WfR0xbfuIQBY5W5
         mhD0aYGZKAfAki2OKM73iUNslX3h/IlhTDSCdbqPNrXg+ynyVS3stBCqNvefrtH6fCpz
         Efpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798843625; x=1799448425;
        h=content-type:references:in-reply-to:subject:cc:to:from:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQJKeOfZLFHD04F/YZRA1CBnza1mHp8Fykqr7PvPMNI=;
        b=yqPoCiZinqO4GRRBiC18ijKWAdee6kqjwD8K/cF8Mq8gAMNFy40npAsw1Z8sKIhklT
         LCCvEtFRZ9OxLA6PAV3uzMcXO3Si/0+2pbYNP+wH9RGOM93Tca6iDszoxUBTpx2pfdjE
         OK2NrFJr59oroyYt/92JO+nfGDHcyBaooiEF3tgiotnb2s5+JH+PLvrz7TQOrmMBTyo6
         BZ+AgKWnlK6shKd0U8TtBz3DUjnlIWLwLI26vU82PzkUPw8ugilM/akidd5Zlx6pHD68
         Q/HuyUVZ3X6749aCDxQYo4Rgt0L3WzZs8JSKCGVtshscdnCrNEJOCczRjDimws3q/Uaa
         z0Aw==
X-Forwarded-Encrypted: i=1; AL+hErFtuvs5wptVqhA1XzTSYkgHIQ9HfOr7s7kdXQLe5Lql8j6AIF2+FRgHxmblBAxcBA7eQRIX2BY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGPBO/om4mYaZtyn3uW3Mx9PFSzznyWs3H2dvzKKcQc1uOMDyHj
	AgmsTC8Ox92Wx7QkYNan11LCi+9A8U+EYijNQnNPMNRY/q6h3a3W8YDJ
X-Gm-Gg: AZFdTZfu2g8ICSak6oicqAkQZ1ZwNwPkPKsw8tfGDiGGMqg9dcEPqUArJB32o1KC4OC
	oivtmNT90JOyN9/Ybib2WIY06+VoUulUgNxMu+9hGzrjnGD5yMoY0JFPkZGVH5WkfxVBq0plEAf
	fE1LZWCxUvPlxV8DHq6SiCyFmdXE3MjvKRkb6PNKhhdxaKJblhoiD2b0iRvHCiiUoWqcj/aYvGt
	wI7FjRIL30Zg0zu7ZVlLF6D5JotZeEJAsHHGtVZri0pnCS6bP4ShSLSemP81SRshfYvWCb95rLZ
	7P1tXAnWG3/CJKxdCDS/DDwhzDA+mRX5hQWIt3L0pNaNKkX/8lJpVyr9D6oMCABrKvhD++JusAu
	/EXXiorI/EPUbHJxsGU2L0ywuB84+ojG5GVnmdFAtmGKKtn2GBEKB1dFDt99WrzKeq0IC49I6IT
	cSnSTj/YfWUsc7WgYD9KvtbsV7rulnMk85Ut900Sy802h4qH1nUcO03/uacfu7j6+CM6FJcpSA+
	KsYs4WkVBdCv2BLsaYWTyGoqKX/S3qzEH5Xys25iyKx2D25UhYFr09ee+SiQ0Xy2urMA2hqqagF
	Hqf/8sbholcwUWWVL2VkFzJASLaToiD5U6foxMdjIA==
X-Received: by 2002:a05:6214:5092:b0:924:88d2:14f4 with SMTP id 6a1803df08f44-9249fe22d1emr529578236d6.22.1798843624693;
        Fri, 01 Jan 2027 14:47:04 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9268410125csm134888436d6.30.2027.01.01.14.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:47:04 -0800 (PST)
Message-ID: <6b382ce8.71111084.173244.2408@mx.google.com>
Date: Fri, 01 Jan 2027 17:46:57 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: syzbot@kernel.org
Cc: syzkaller-upstream-moderation@googlegroups.com, nogikh@google.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v2] USB: serial: ti_usb_3410_5052: zero-initialize ti_uart_config
In-Reply-To: <c8a97e94-2a88-4403-a52a-c490e36e265f@mail.kernel.org>
References: <c8a97e94-2a88-4403-a52a-c490e36e265f@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list

#syz upstream
